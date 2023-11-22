From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add libglvnd to rpath
Date: Wed, 22 Nov 2023 19:08:45 +0000
Message-ID: <268715.c1823340042@nixpkgs.nixlore.dev>
In-Reply-To: <268715@nixpkgs.nixlore.dev>
References: <268715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268715#issuecomment-1823340042
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this fix actually works. I'm still getting the same symptoms (tray icon, but the gui doesn't open, and libEGL.so errors in the log) with nixpkgs fdc53c5b2f1ee4446dd5709b06a071353d8f991a
