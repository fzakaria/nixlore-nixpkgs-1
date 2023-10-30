From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: 16.0.0 -> 17.0.1
Date: Mon, 30 Oct 2023 17:58:09 +0000
Message-ID: <263530.c1785766112@nixpkgs.nixlore.dev>
In-Reply-To: <263530@nixpkgs.nixlore.dev>
References: <263530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263530#issuecomment-1785766112
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Believe the NixOS tests fail because of https://github.com/NixOS/nixpkgs/pull/254268 and https://github.com/NixOS/nixpkgs/issues/216989 and the fact that the module uses `ensureUsers` -- not related to this PR.
Have not seen a final decision on what the fix will be to make changes to the module, but don't think it should affect merging this one.
