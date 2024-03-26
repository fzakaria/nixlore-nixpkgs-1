From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: allow selecting qt5 or 6 and gtk3 or 4
Date: Tue, 26 Mar 2024 10:53:21 +0000
Message-ID: <292148.c2020111526@nixpkgs.nixlore.dev>
In-Reply-To: <292148@nixpkgs.nixlore.dev>
References: <292148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292148#issuecomment-2020111526
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No magic. So, it looks like we need four packages, then: `vivaldi-gtk3-qt5`, `vivaldi-gtk4-qt5`, `vivaldi-gtk3-qt6` and `vivaldi-gtk4-qt6`, each of which is a simple `vivaldi.override { ... }` with the relevant selections for gtk and qt.
