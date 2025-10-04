From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lswmi: init at v1.2.0
Date: Sat, 04 Oct 2025 17:41:06 +0000
Message-ID: <423087.c3368438905@nixpkgs.nixlore.dev>
In-Reply-To: <423087@nixpkgs.nixlore.dev>
References: <423087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423087#issuecomment-3368438905
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >    How realistic is it that it will be used by other people?

> There is only one star on the Github Repository

This is an essential tool for kernel development targeting wmi, referenced in kernel documentation eg: [here](https://docs.kernel.org/wmi/driver-development-guide.html). 

https://github.com/search?q=repo%3Atorvalds%2Flinux%20%22struct%20wmi_driver%22&type=code

Hacking on any of these modules or writing a new one requires this tool.

> > Is the software actively maintained upstream?

> The last commit was more than one year ago

The volume of commits or the number of stars is completely irrelevant. It's relatively feature complete.
