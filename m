From: "saipavanc" <saipavanc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpclient refers to /usr/bin/gpservice
Date: Sat, 30 Nov 2024 08:33:38 +0000
Message-ID: <350111.c2508886954@nixpkgs.nixlore.dev>
In-Reply-To: <350111@nixpkgs.nixlore.dev>
References: <350111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350111#issuecomment-2508886954
X-GitHub-Login: saipavanc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for the clarification. I was wondering what I could do, but did not find anything at all to help. This finally was progress. Still not complete yet, I tried the following:
```
sudo  gpclient --fix-openssl connect <portal> --browser brave
[2024-11-30T08:30:27Z INFO  gpclient::cli] gpclient started: 2.3.9 (2024-11-20)
[2024-11-30T08:30:27Z INFO  gpapi::portal::prelogin] Portal prelogin with user_agent: PAN GlobalProtect
[2024-11-30T08:30:27Z INFO  gpapi::portal::prelogin] Perform prelogin, user_agent: PAN GlobalProtect
[2024-11-30T08:30:28Z INFO  gpauth::cli] gpauth started: 2.3.9 (2024-11-20)
[2024-11-30T08:30:28Z INFO  gpauth::cli] Fixing OpenSSL environment
[2024-11-30T08:30:28Z INFO  gpapi::process::browser_authenticator] Launching browser: brave
[2024-11-30T08:30:28Z INFO  gpauth::cli] Please continue the authentication process in the default browser
[2024-11-30T08:30:28Z INFO  gpauth::cli] Listening authentication data on port 45389
[2024-11-30T08:30:28Z INFO  gpauth::cli] If it hangs, please check the logs at `/tmp/gpcallback.log` for more information

```
I am able to finish the SAML authentication, but the terminal is stuck on this command. Is there anything I can do to fix this? I looked at the log, and it has nothing by the port number in one line.
