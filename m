From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sat, 30 Nov 2024 08:44:53 +0000
Message-ID: <353651.c2508889699@nixpkgs.nixlore.dev>
In-Reply-To: <353651@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#issuecomment-2508889699
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I just remembered that we could do this whole socket thing via tmpfilesd so that the service runs always with DynamicUser and only the RuntimeDir has to share a group with the reverse proxy
