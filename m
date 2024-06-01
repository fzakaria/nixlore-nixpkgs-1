From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] chromedriver: 125.0.6422.78 -> 125.0.6422.141, {ungoogled-,}chromium: 125.0.6422.112 -> 125.0.6422.141
Date: Sat, 01 Jun 2024 23:28:46 +0000
Message-ID: <316313.c2143627068@nixpkgs.nixlore.dev>
In-Reply-To: <316313@nixpkgs.nixlore.dev>
References: <316313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316313#issuecomment-2143627068
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse did you run the resulting binary on a 24.05 or unstable based system?

Because the `chromium` stable backports usually don't get any testing from us (@networkException and I) apart from simply building the VM test.

Some helping hand for testing and verifying the stable backports would be.. well.. helpful :)
