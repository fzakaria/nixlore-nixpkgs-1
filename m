From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: seg faults when going into settings
Date: Thu, 08 May 2025 19:24:12 +0000
Message-ID: <405320.c2864060492@nixpkgs.nixlore.dev>
In-Reply-To: <405320@nixpkgs.nixlore.dev>
References: <405320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405320#issuecomment-2864060492
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, also chat settings. Seems fine. That tab could contain problematic custom themes. Could you remove those on a different device, log out and back in so they hopefully get "un-cached", and see if that helps?
