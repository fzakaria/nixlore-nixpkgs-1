From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam-fhsenv-rootfs
Date: Fri, 22 Nov 2024 07:09:24 +0000
Message-ID: <357426.c2493021381@nixpkgs.nixlore.dev>
In-Reply-To: <357426@nixpkgs.nixlore.dev>
References: <357426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357426#issuecomment-2493021381
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AxiteYT why do you have libreoffice-qt in your `fonts.packages`? That is what's causing the issue.
