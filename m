From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 13 Nov 2023 02:43:34 +0000
Message-ID: <265783.c1807393238@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#issuecomment-1807393238
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dosent ``/proc``  only contain the details of running processes?  
Since this is a oneshot it runs and dies, making the entry in proc only last a short time, right?

Regardless of that the ``data.json`` will contain the ldap password.  
Unfortunately that is unavoidable due to the fact that secrets do [have to be plaintext](https://bitwarden.com/help/directory-sync-cli/#dbus-errors)  
It would be possible to delete it after the program ends, I'll see if I can get that working.  
As far as I cna tell it wont have an impact on performance.
