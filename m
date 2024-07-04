From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Thu, 04 Jul 2024 14:37:10 +0000
Message-ID: <315409.c2209144978@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#issuecomment-2209144978
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa all the libraries in buildinput are used by some feature of the software, I promise :) this is just devendoring of the libs in there : 

- https://github.com/ossia/libossia/blob/master/cmake/OssiaDeps.cmake
- https://github.com/ossia/score/tree/master/3rdparty
