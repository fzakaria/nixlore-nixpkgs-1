From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sun, 17 Mar 2024 17:39:33 +0000
Message-ID: <293058.c2002550473@nixpkgs.nixlore.dev>
In-Reply-To: <293058@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#issuecomment-2002550473
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As we only use vendorMonado.src below, we should be able to get rid of this completely and only keep the pinned Monado source (the value of fetchFromGitLab) in a variable

We need wivrn and monado to implement find_package support...
