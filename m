From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: init at 1.273.0
Date: Wed, 19 Feb 2025 12:33:40 +0000
Message-ID: <381276.c2668524663@nixpkgs.nixlore.dev>
In-Reply-To: <381276@nixpkgs.nixlore.dev>
References: <381276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381276#issuecomment-2668524663
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a way to enable auto update with npm packages? Or is a custom update script needed, as it has been done in the example you gave me?
> 
> I looked up other packages and I think there are no ways to update npm packages with tarball source automatically other than custom script.

I just added an `update.sh` script, which is based on the example given by @donovanglover.
It worked like intedended locally :)
