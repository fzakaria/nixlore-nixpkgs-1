From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Wed, 27 Mar 2024 14:50:37 +0000
Message-ID: <276937.r1963589696@nixpkgs.nixlore.dev>
In-Reply-To: <276937@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#pullrequestreview-1963589696
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

After checking it out again and doing a final review actually installing (not using nixpkgs-review) I discovered we missed the desktop-file and icons:
https://github.com/egara/buttermanager/tree/master/packaging
https://github.com/egara/buttermanager/blob/master/install/native_install.sh#L54
sorry 🐱

But other than that works still after removing the qtWrapperArgs 🙏🏻
