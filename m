From: "Zercerium" <Zercerium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker fish completion not up to date
Date: Sat, 10 Aug 2024 09:30:27 +0000
Message-ID: <333641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333641
X-GitHub-Login: Zercerium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/5e0ca22929f3342b19569b21b2f3462f053e497b/pkgs/applications/virtualization/docker/default.nix#L238

If I understand things correct, this completion file is not up-to-date (it doesn't support the new `docker compose` syntax) and the new way to install fish completions is to use: 

```
# https://docs.docker.com/config/completion/#fish
mkdir -p ~/.config/fish/completions
docker completion fish > ~/.config/fish/completions/docker.fish
```

after I used this command to add the completion to my user completions, the completion for docker with fish works fine

(I'm quite unsure why this file contains to exist in the docker/cli repo while the project https://github.com/barnybug/docker-fish-completion is abandoned and there is the new cli completion generation method) 

thanks a lot for looking into it!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333641
