From: "jab" <jab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.bidict` on darwin
Date: Fri, 29 Mar 2024 19:44:29 +0000
Message-ID: <299933.c2027669346@nixpkgs.nixlore.dev>
In-Reply-To: <299933@nixpkgs.nixlore.dev>
References: <299933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299933#issuecomment-2027669346
X-GitHub-Login: jab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work, @shivaraj-bh. 🕵️

It looks like 92c34d01035c9bca16ad8d5b6c2babdad24bb87a is the commit that upgraded to pytest 8, but that was [merged](#300044) two weeks ago. So I'm not sure how this passed for https://github.com/NixOS/nixpkgs/commit/76ea2eb90fc9f732662055fc0e07b3e155ad2e84 4 days ago.
