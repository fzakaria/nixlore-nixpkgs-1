From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Jitsi
Date: Tue, 21 Nov 2023 23:56:21 +0000
Message-ID: <268636.c1821877872@nixpkgs.nixlore.dev>
In-Reply-To: <268636@nixpkgs.nixlore.dev>
References: <268636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268636#issuecomment-1821877872
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the log after running ```nix log /nix/store/rnlhvsmxjsnsdzbhpva6ah4wyg3bmqcb-templated-jitsi-meet.drv``` from terminal. Hopefully, this is what you are looking for.
```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/rnlhvsmxjsnsdzbhpva6ah4wyg3bmqcb-templated-jitsi-meet.drv^*'
error: failed processing files:
        FailedJobs(
        "static/404.html": Permission denied (os error 13) at path "/build/static/.tmp4wVNXb"
)
```
