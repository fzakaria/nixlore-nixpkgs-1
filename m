From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Remove old / unused JDK derivations
Date: Sun, 10 Nov 2024 20:09:02 +0000
Message-ID: <313208.c2466892632@nixpkgs.nixlore.dev>
In-Reply-To: <313208@nixpkgs.nixlore.dev>
References: <313208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313208#issuecomment-2466892632
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe AdoptOpenJDK is already gone, and the Oracle JDK definitely is. Zulu can indeed go once we have OpenJDK/OpenJFX on Darwin, although we’d lose JDK 8 on `aarch64-darwin`, which I think is acceptable. (Alternatively we could keep Zulu for bootstrap and ditch Temurin.) Graal is its whole own thing so I don’t have an opinion on it although IIRC @thiagokokada was planning on not maintaining it any more. I believe the JetBrains products require their JDK so it should probably be maintained by maintainers of JetBrains products in Nixpkgs. I don’t personally see the point of Corretto since AFAICT it’s just a vanilla OpenJDK build like ours and Temurin but apparently @rollf does :)
