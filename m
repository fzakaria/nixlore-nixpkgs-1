From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: allow synapse to write to directories of unix socket paths
Date: Fri, 15 Mar 2024 17:44:21 +0000
Message-ID: <292473.c2000148144@nixpkgs.nixlore.dev>
In-Reply-To: <292473@nixpkgs.nixlore.dev>
References: <292473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292473#issuecomment-2000148144
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't bypass file system permissions, its just a bind mount (compared to `ReadPaths` not a read only bind mount)
