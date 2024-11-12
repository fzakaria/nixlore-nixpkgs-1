From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass: fix login failures caused by missing TLS certificates
Date: Tue, 12 Nov 2024 16:34:46 +0000
Message-ID: <355388.c2471010345@nixpkgs.nixlore.dev>
In-Reply-To: <355388@nixpkgs.nixlore.dev>
References: <355388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355388#issuecomment-2471010345
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this and #355197 combined beside the nixpkgs-review and was able to login successfully - tray-icon working.

![image](https://github.com/user-attachments/assets/3288c9a4-02d5-47b4-98aa-77a1e74f18da)
Only the application-icon seems to be not working/missing (gnome) - might need a reboot or cache issue 🙏🏻
