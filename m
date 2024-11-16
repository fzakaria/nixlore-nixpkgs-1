From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma6: black screen with a cursor after login
Date: Sat, 16 Nov 2024 09:15:45 +0000
Message-ID: <315246.c2480489609@nixpkgs.nixlore.dev>
In-Reply-To: <315246@nixpkgs.nixlore.dev>
References: <315246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315246#issuecomment-2480489609
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you check the package dependency chain for qt5 libraries instead of qt6? (May have run into this same problem, but don't have any of the same packages mentioned so far.)

Try to find some packages that are installed on your machine but merely installed on other people's machines. Remove them and see if the issue has gone. If yes, you may be probably meeting the same issue.
