From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM: Can't login into plasma wayland sessions / sddm-helper exited with 1
Date: Tue, 26 Mar 2024 10:23:37 +0000
Message-ID: <287646.c2020047661@nixpkgs.nixlore.dev>
In-Reply-To: <287646@nixpkgs.nixlore.dev>
References: <287646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287646#issuecomment-2020047661
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm https://github.com/sddm/sddm/issues/1391#issuecomment-2018562365 fixed the issue. Perhaps we apply this patch to SDDM in nixpkgs?
