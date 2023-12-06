From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] normaliz: init at 3.10.1
Date: Wed, 06 Dec 2023 22:59:07 +0000
Message-ID: <272530.c1843823861@nixpkgs.nixlore.dev>
In-Reply-To: <272530@nixpkgs.nixlore.dev>
References: <272530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272530#issuecomment-1843823861
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @yannickulrich, welcome to nixpkgs!

I've had a look at upstream, and this package currently seem to be missing a lot of [optional dependencies](https://github.com/Normaliz/Normaliz/tree/master#optional-packages), which seems to reduce the amount of features in the program by quite a bit? I don't know this program, so do you know to what degree these features should be considered optional, or whether this is core functionality? (most of these aren't trivial to add, because they aren't packaged yet)
