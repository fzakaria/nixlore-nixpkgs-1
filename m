From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: whatsapp-for-linux: wrong mainProgram
Date: Thu, 30 Jan 2025 13:30:39 +0000
Message-ID: <377920.c2624524230@nixpkgs.nixlore.dev>
In-Reply-To: <377920@nixpkgs.nixlore.dev>
References: <377920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377920#issuecomment-2624524230
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notably, the repo is now a redirect to https://github.com/xeco23/WasIstLos. It seems the original creator renamed their account, as well as the repo, the latter of which caused issues with flathub for containing "WhatsApp" in the name, see [this issue](https://github.com/flathub/com.github.eneshecan.WhatsAppForLinux/issues/14)
IIUC the process, this package should be updated to the new name under `by-name/wa` and create an alias for the old version.
Link to release with the name change: https://github.com/xeco23/WasIstLos/releases/tag/v1.7.0
