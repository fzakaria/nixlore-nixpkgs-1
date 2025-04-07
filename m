From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Mon, 07 Apr 2025 10:16:59 +0000
Message-ID: <396271.r2746290834@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#pullrequestreview-2746290834
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Rest LGTM. I still think there's value in replacing `libicu`, `libcrypto`, `libssl`, and maybe `libQt6*` (even though qt libs tend to conflict between major versions, but they can always get re-added without much trouble). But appearantely the entire `qml` dir cannot be replaced with `qtdeclarative`, sorry for causing confusion.
