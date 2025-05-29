From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epson_201310w: init at 1.0.1
Date: Thu, 29 May 2025 17:17:15 +0000
Message-ID: <411842.r2879035610@nixpkgs.nixlore.dev>
In-Reply-To: <411842@nixpkgs.nixlore.dev>
References: <411842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411842#pullrequestreview-2879035610
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

##### Possible improvements

All those commits on top of the "init at 1.0.1"-commit [should be squashed](https://github.com/NixOS/nixpkgs/blob/4faa5f5321320e49a78ae7848582f684d64783e9/CONTRIBUTING.md#commit-conventions) into the "init at 1.0.1"-commit.

Otherwise, looks good to me!

##### Comments

Tested again, this time without rebasing: The driver produces output data without error.
