From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems trying to automate `cryptsetup-askpass` and ideas for improvement
Date: Tue, 30 Sep 2025 14:07:08 +0000
Message-ID: <296452.c3352374566@nixpkgs.nixlore.dev>
In-Reply-To: <296452@nixpkgs.nixlore.dev>
References: <296452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296452#issuecomment-3352374566
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So detecting when EOF is reached displayign an error message and exiting is covered by [#298592](https://github.com/NixOS/nixpkgs/pull/298592).

Is anyone working on better feedback for correct and incorrect passphrase entry?
