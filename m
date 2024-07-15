From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Mon, 15 Jul 2024 11:36:15 +0000
Message-ID: <264454.c2228291663@nixpkgs.nixlore.dev>
In-Reply-To: <264454@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#issuecomment-2228291663
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Any progress here? 😊
> 
> We need:
> 
>     1. @nyabinary to rebase this on top of current nixpkgs and update to the current version of Portmaster.
> 
>     2. Other people to try out this module and see if it works reliably, I raraly had issues with it not starting on boot, even though `wantedBy = [ "multi-user.target" ];` is set.
> 
> 
> Apart from that, I think we should move other planned features into a follow up release and aim for a timely merge of the current feature-set.
> 
> > Could this package work without the SPN? [The upstream seems sus to me](https://github.com/safing/portmaster/issues/1598#issuecomment-2199794781), but the monitoring UI and firewall management is kinda nice.
> 
> That's more of a Portmaster question. Yes you can use it without using the SPN. The SPN is a paid feaure afterall and you'd need to sign it to use it. However most of the monitoring and firewall work without an account out of the box.
> 
> If you're asking whether the package can be build without even including the SPN: Not at the moment.

I'll do that, but we need a module too, most likely to get the GUI working n such.
