From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6packages.qtwayland: pull upstream fixes for crashes on screen changes
Date: Wed, 17 Jul 2024 12:15:33 +0000
Message-ID: <327833.c2233179247@nixpkgs.nixlore.dev>
In-Reply-To: <327833@nixpkgs.nixlore.dev>
References: <327833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327833#issuecomment-2233179247
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 Qt 6.7.3 is scheduled for release on 30.08.2024 and this bug affects basically every plasma+wayland user. It also might affect users of KDE/Qt apps on other DEs, for example someone mentioned krunner crashing even under Sway. It might be worth backporting.
