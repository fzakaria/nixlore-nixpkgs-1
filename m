From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: Can't declare devices in nixos config unless overrideDevice is false
Date: Mon, 17 Mar 2025 19:45:22 +0000
Message-ID: <326704.c2730658570@nixpkgs.nixlore.dev>
In-Reply-To: <326704@nixpkgs.nixlore.dev>
References: <326704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326704#issuecomment-2730658570
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so in the browser when you do `http://localhost:8384/` you'll get the cookies in the response, and then using them in other requests makes everything else work.

But from what I was able to tell, api key should work too... . And now I tried again and particular calls seems to be working, soooo WTH? :D . I still have some devices missing every time I ran that script.
