From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scalene: init at 1.5.38
Date: Fri, 29 Mar 2024 16:52:10 +0000
Message-ID: <293107.c2027479456@nixpkgs.nixlore.dev>
In-Reply-To: <293107@nixpkgs.nixlore.dev>
References: <293107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293107#issuecomment-2027479456
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a-n-n-a-l-e-e Thank you! Now, do you have an idea how I can enable or disable tests by platform? The failing tests (for me) are expecting Apple hardware. 

EDIT: The scalene [repo](https://github.com/plasma-umass/scalene) has removed these failing tests. I'll mark them as disabled with a note to remove on the next update.
