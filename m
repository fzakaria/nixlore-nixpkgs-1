From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpsoffice-365: init at 12.8.2.18605
Date: Sun, 26 Oct 2025 01:51:40 +0000
Message-ID: <353985.c3447930113@nixpkgs.nixlore.dev>
In-Reply-To: <353985@nixpkgs.nixlore.dev>
References: <353985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353985#issuecomment-3447930113
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The download package for Linux x64 on the [WPS 365 official website](https://365.wps.cn/home) has been changed to `wps-office_12.1.2.22550.AK.preload.sw_amd64.deb`, version 12.1.2.22550. Compared to `wpsoffice-cn`, this seems to be an outdated package. Additionally, WPS 365 performs no significantly differently from wpsoffice-cn on Linux. Therefore, would it be appropriate to close this pull request?
