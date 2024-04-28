From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: 0.8.0 -> 0.8.1
Date: Sun, 28 Apr 2024 06:12:11 +0000
Message-ID: <307331.c2081349681@nixpkgs.nixlore.dev>
In-Reply-To: <307331@nixpkgs.nixlore.dev>
References: <307331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307331#issuecomment-2081349681
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream messed up a bit, they bumped the version to 0.8.0.10 (Kareadita/Kavita@38dd4a97db1ff55bce8490235bf6365c4075956c), tagged 0.8.1, and then corrected the version in the immediately following commit (Kareadita/Kavita@3c9565468ad5494aef11dace62ba4b18b0c7d7f3).

They ran their release workflow ([here](https://github.com/Kareadita/Kavita/actions/runs/8790386491)) with the corrected version, so we should package the corrected version too. Otherwise it prints warnings every ~hour.
