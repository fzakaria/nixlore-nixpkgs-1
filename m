From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri-qt6.lomiri-weather-app: init at 6.2.0-unstable-2026-03-21
Date: Tue, 24 Mar 2026 20:46:05 +0000
Message-ID: <381300.c4121251422@nixpkgs.nixlore.dev>
In-Reply-To: <381300@nixpkgs.nixlore.dev>
References: <381300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381300#issuecomment-4121251422
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds, but relies on `qt5.qtwebengine`, which is marked insecure now. Drafting until `lomiri-qt6` package set is in: https://github.com/NixOS/nixpkgs/pull/467662
