From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: livebook: doesn't work as a service
Date: Thu, 25 Jul 2024 11:12:56 +0000
Message-ID: <329869.c2250075662@nixpkgs.nixlore.dev>
In-Reply-To: <329869@nixpkgs.nixlore.dev>
References: <329869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329869#issuecomment-2250075662
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@q60: Thank you for reporting this issue. I am ashamed to admit that I have actually known about this for a while now, without doing anything about it. Now that someone else is having problems with the service, I'll prioritize getting something done soon.

I'm not actually sure what's going wrong, but it seems like the service hangs in the `tr` command. As far as I remember it ends up using 100% cpu and just loop forever. I'll try to take a look at it later this week.
