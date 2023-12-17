From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] angie: init at 1.4.0
Date: Sun, 17 Dec 2023 19:30:29 +0000
Message-ID: <268806.c1859259011@nixpkgs.nixlore.dev>
In-Reply-To: <268806@nixpkgs.nixlore.dev>
References: <268806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268806#issuecomment-1859259011
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nom-build nixpkgs/ -A angie.passthru.tests -A angie-console-light.passthru.tests -A nginx.passthru.tests
error: attribute 'angie' missing

       at /dev/shm/nixpkgs-review/pr-268806-1/nixpkgs/pkgs/servers/http/angie/default.nix:35:13:

           34|   passthru.tests = {
           35|     angie = nixosTests.nginx-variants.angie;
             |             ^
           36|     angie-api = nixosTests.angie-api;
       Did you mean Angie?
```
