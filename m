From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Balatro demo not working on NixOS steam via Proton
Date: Fri, 26 Jan 2024 15:44:15 +0000
Message-ID: <268518.c1912275397@nixpkgs.nixlore.dev>
In-Reply-To: <268518@nixpkgs.nixlore.dev>
References: <268518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268518#issuecomment-1912275397
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was that I had `SDL_VIDEODRIVER` set in my environment. Clearing it fixed the issue!
