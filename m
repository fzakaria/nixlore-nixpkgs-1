From: "rschulman" <rschulman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build flutter app with flutter 3.19 new Gradle structure
Date: Wed, 09 Oct 2024 17:23:29 +0000
Message-ID: <289936.c2402889787@nixpkgs.nixlore.dev>
In-Reply-To: <289936@nixpkgs.nixlore.dev>
References: <289936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289936#issuecomment-2402889787
X-GitHub-Login: rschulman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm still dealing with this issue, and one thing I've noticed is that it only happens in Android Studio when gradle tries to sync. Running flutter from the command line works fine, which is interesting.
