From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: transcode
Date: Thu, 02 Jan 2025 22:21:15 +0000
Message-ID: <369573.c2568453401@nixpkgs.nixlore.dev>
In-Reply-To: <369573@nixpkgs.nixlore.dev>
References: <369573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369573#issuecomment-2568453401
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try doing `kdePackages.k3b.override { transcode = null; }`
this worked for me.
