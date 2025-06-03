From: "johnnyfleet" <johnnyfleet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluemail: Redirect of OAuth flow fails
Date: Tue, 03 Jun 2025 09:23:18 +0000
Message-ID: <411000.c2934323004@nixpkgs.nixlore.dev>
In-Reply-To: <411000@nixpkgs.nixlore.dev>
References: <411000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411000#issuecomment-2934323004
X-GitHub-Login: johnnyfleet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @FliegendeWurst. However this issue seems to persist, even with the updated version. 

I think there may be an issue with the redirect back from browser to the app to complete the OAuth flow. I tried firefox and it is stuck waiting to redirect but never does. Trying with chrome I get the option to choose where to redirect to (see screenshot)

![Image](https://github.com/user-attachments/assets/2aed20d8-a314-4e30-8040-65ad60015cd0)

Perhaps it may be how I'm testing that is causing the problem? I removed the main package from my system to make sure clean, then built the version from the PR and running manually from the nix store. Maybe because its not installed properly it can't redirect back? 

I am using wayland but I think I also have the Wayland to X11 video bridge to make some apps work. Not sure if that matters. 

I wonder if there is an auth flow issue in my system config (i.e. is it a _me_ issue)?

I can add an email account using manual setup, but its a bit of a pain setting up app passwords in google and using imap settings manually.
