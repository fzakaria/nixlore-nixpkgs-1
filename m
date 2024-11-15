From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages_latest.nodejs
Date: Fri, 15 Nov 2024 05:35:45 +0000
Message-ID: <355919.c2477998815@nixpkgs.nixlore.dev>
In-Reply-To: <355919@nixpkgs.nixlore.dev>
References: <355919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355919#issuecomment-2477998815
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> OK that's definitely interesting! Could you confirm if the test passes if you revert [nodejs/node@a094a81](https://github.com/nodejs/node/commit/a094a8166cd772f89e92b5deef168e5e599fa815)?

Well this patch does not apply. https://github.com/JohnRTitor/nixpkgs/commit/24c5cc0adbf278652bdbf5695674f824f7f20c23
