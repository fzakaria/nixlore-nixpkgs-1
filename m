From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix cross compilation
Date: Thu, 04 Apr 2024 11:00:10 +0000
Message-ID: <299031.c2036852688@nixpkgs.nixlore.dev>
In-Reply-To: <299031@nixpkgs.nixlore.dev>
References: <299031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299031#issuecomment-2036852688
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xdg-utils was used in the chromium shell wrapper. It's not used in the chromium build itself. I can check if https://github.com/NixOS/nixpkgs/pull/298515 fixes the issue.
