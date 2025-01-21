From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: Fix Qt support
Date: Tue, 21 Jan 2025 12:41:32 +0000
Message-ID: <375279.c2604630191@nixpkgs.nixlore.dev>
In-Reply-To: <375279@nixpkgs.nixlore.dev>
References: <375279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375279#issuecomment-2604630191
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using Wayland? If yes, global menus are not supported in Electron/Chromium based apps in Wayland sessions. (Upstream bug: https://github.com/electron/electron/issues/34335)
