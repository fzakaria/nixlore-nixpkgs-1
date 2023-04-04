From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Interface for optional unfree dependencies
Date: Tue, 04 Apr 2023 20:47:17 +0000
Message-ID: <295032.c1988792986@nixpkgs.nixlore.dev>
In-Reply-To: <295032@nixpkgs.nixlore.dev>
References: <295032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295032#issuecomment-1988792986
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A point that may not be accurate: if there is an global option to turn on "enableUnfree" for all packages (if the option exists), the name of the option should be "preferUnfree", not "enableUnfree" or "allowUnfree". As NixOS is a community-driven distribution, not a commercial one, it's probably not one of the development goals to prefer opting in proprietary source. On the contrary, "enableUnfree" just provides a little convenience for the user, making it easier to fill in the lack of functionality (and this lack may not affect the use of other users).

By the way, I don't think anyone will actually say "hey, if there are proprietary sources, please try to bring them, the more complete the better", right?
