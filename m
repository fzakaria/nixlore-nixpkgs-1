From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 400 error when immich client interacts with immich server.
Date: Sun, 06 Oct 2024 22:53:53 +0000
Message-ID: <346275.c2395619088@nixpkgs.nixlore.dev>
In-Reply-To: <346275@nixpkgs.nixlore.dev>
References: <346275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346275#issuecomment-2395619088
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've got `machine-learning = { enable = false; };` sadly because it wont build with cuda enabled (for 1.115 at least).

FYI: You don't need a GPU to use Immich's machine learning features. It works just fine on my 7y/o 15W CPU alone.
