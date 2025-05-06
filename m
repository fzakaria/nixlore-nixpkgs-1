From: "supinie" <supinie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: servo: fails to launch on aarch64-linux
Date: Tue, 06 May 2025 09:04:41 +0000
Message-ID: <403813.c2853801865@nixpkgs.nixlore.dev>
In-Reply-To: <403813@nixpkgs.nixlore.dev>
References: <403813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403813#issuecomment-2853801865
X-GitHub-Login: supinie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @theoparis, thanks for bringing this to our attention. I've put together a PR including the additional build flag as mentioned in the servo issue and am currently running a test build on my machine now. I will publish if that passes and link it to this issue for you to test (I do not have an aarch64 machine) if that's okay :)
