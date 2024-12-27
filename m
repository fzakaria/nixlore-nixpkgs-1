From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ananicy-cpp
Date: Fri, 27 Dec 2024 08:10:54 +0000
Message-ID: <367925.c2563440669@nixpkgs.nixlore.dev>
In-Reply-To: <367925@nixpkgs.nixlore.dev>
References: <367925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367925#issuecomment-2563440669
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the module fetches the rules from ananicy package, which couldn't be built due to schedtool build error.

Just set rulesProvider to ananicy-rules-cachyos.
