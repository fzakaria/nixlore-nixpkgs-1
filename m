From: "rwolfson" <rwolfson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Tue, 24 Dec 2024 21:06:34 +0000
Message-ID: <344875.c2561453183@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2561453183
X-GitHub-Login: rwolfson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may not be the exact same issue you are facing, but on Arch, I can work around the white web login box with environment variable `WEBKIT_DISABLE_DMABUF_RENDERER=1`. I have downstream issues after that, but it gets past that particular issue
