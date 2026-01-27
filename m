From: "valentinegb" <valentinegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add darwin support
Date: Tue, 27 Jan 2026 19:06:16 +0000
Message-ID: <420528.c3806990422@nixpkgs.nixlore.dev>
In-Reply-To: <420528@nixpkgs.nixlore.dev>
References: <420528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420528#issuecomment-3806990422
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested commit b035559ec9af (which is a few pushes behind, sorry) on a 2020 M1 MacBook Air with macOS 26.2 (25C56) with no error! Was able to open the project manager and open an existing project just fine. I will note though that no app bundle was produced, instead a Linux desktop file was produced, which is not useful on Mac.
