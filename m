From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {,nixos/}pocket-id: 0.53.0 -> 1.1.0
Date: Wed, 28 May 2025 18:43:29 +0000
Message-ID: <411229.c2917283282@nixpkgs.nixlore.dev>
In-Reply-To: <411229@nixpkgs.nixlore.dev>
References: <411229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411229#issuecomment-2917283282
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We noticed an issue with the image loading like the logo and background falling back to their alt text due to 404 responses
For now I'm rolling back from 1.1.0 to 1.0.0 and will figure out the reason when I'm less busy

Edit: looks like even migrating from an old installation (0.53.0) to 1.0.0, the issue with loading images persist. Deleting the dataDir fixes it it. I'm marking this as draft for the meantime
