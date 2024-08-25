From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invidious fails to load
Date: Sun, 25 Aug 2024 11:09:49 +0000
Message-ID: <336358.c2308784642@nixpkgs.nixlore.dev>
In-Reply-To: <336358@nixpkgs.nixlore.dev>
References: <336358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336358#issuecomment-2308784642
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hi, yes this is very likely due to youtube blocking invidious instances (see also [iv-org/invidious#4734](https://github.com/iv-org/invidious/issues/4734) for a similar (or potentially the same) issue). currently, invidious master can be made to work with some configuration and when running `inv_sig_helper`, but there hasn't been a new upstream release yet with the changes.
> 
> @GaetanLepage what do you think? should we package the master branch again (and also `inv_sig_helper` to make it work)?

On my end, the subscription feed is displaying ok. However, I cannot watch any video:
![image](https://github.com/user-attachments/assets/fa859c26-a784-41b5-b7de-3aa804bed83e)

I have recently tried to use the master branch, but it didn't help, so I don't know.
I haven't try `inv_sig_helper` though...
