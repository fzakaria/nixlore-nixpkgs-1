From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Sat, 20 Apr 2024 02:03:30 +0000
Message-ID: <303010.c2067512465@nixpkgs.nixlore.dev>
In-Reply-To: <303010@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#issuecomment-2067512465
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not been able to convince tests to pass. There are odd filesystem permission issues with the tests running in the build environment. I've revved to the 2.4.5 version that was just released and disabled tests.
