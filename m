From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 29 Jul 2025 09:32:51 +0000
Message-ID: <406725.c3131542031@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-3131542031
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~whenever staging-next is merged to master and the channel advances~ Edit: This PR first needs to be ready. It was waiting on the `libxml2_13`, which has now reached `master`: #425387
> 
> This means @different-error can now use that libxml version:
> 
> > I intend to use the libxml2_13 package once that completes

Unfortunately #425387 did not contain the libxml2_13 changes found in #421740. The master branch currently does not contain [libxml2_13 package](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/libraries/libxml2). Maybe @drupol @leona-ya can shed insights on expected timeline?
