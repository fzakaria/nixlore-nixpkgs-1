From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Tue, 20 May 2025 10:44:47 +0000
Message-ID: <392804.c2893879242@nixpkgs.nixlore.dev>
In-Reply-To: <392804@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#issuecomment-2893879242
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the problem here: i can't really find where this pointer is.. [image](https://private-user-images.githubusercontent.com/117505144/445561159-e65938d7-9217-41a0-9a46-ce31e1553bf0.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NDc3MzgxMDgsIm5iZiI6MTc0NzczNzgwOCwicGF0aCI6Ii8xMTc1MDUxNDQvNDQ1NTYxMTU5LWU2NTkzOGQ3LTkyMTctNDFhMC05YTQ2LWNlMzFlMTU1M2JmMC5wbmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBVkNPRFlMU0E1M1BRSzRaQSUyRjIwMjUwNTIwJTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDI1MDUyMFQxMDQzMjhaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT1kZDc4OTA1NTYyOTM1OWM5NThlYWE1MDVjNmI4ZmE2ZjFmMmQxYTRhZGJiMjJhNTBlNDlmZjJhMjQ4ODZjNTY3JlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCJ9.iM0D_SmQCZ_-G_Qaw0FYZzmDNzzf_cSrl8ZZPwae5ks)

looks like this is the culprit:
https://github.com/NixOS/nixpkgs/blob/8f55ad257761e92f05f42a4dcb10a31847c41c45/nixos/doc/manual/release-notes/rl-2505.section.md?plain=1#L28
