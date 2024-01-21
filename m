From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.1.13 -> 0.1.15
Date: Sun, 21 Jan 2024 16:10:01 +0000
Message-ID: <282358.c1902682174@nixpkgs.nixlore.dev>
In-Reply-To: <282358@nixpkgs.nixlore.dev>
References: <282358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282358#issuecomment-1902682174
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a possible path:

```
/nix/store/pnnqqkva9r3j1bvc08fshwyqpfipx4wi-python3.11-dj-static-0.0.6.drv
└───/: …hook.drv",["out"]),("/nix/store/nsx960896383p46gcwcj15s4mjli1gg2-python3.11-Django-4.2.9.drv",["…
    → /nix/store/nsx960896383p46gcwcj15s4mjli1gg2-python3.11-Django-4.2.9.drv
    └───/: …hook.drv",["out"]),("/nix/store/4m42w9kfdd5nnsk8j1z06aqhqkc6ikqa-python3.11-geoip2-4.7.0.drv",["…
        → /nix/store/4m42w9kfdd5nnsk8j1z06aqhqkc6ikqa-python3.11-geoip2-4.7.0.drv
        └───/: …k.sh.drv",["out"]),("/nix/store/70k3mx67m68shafb2if62d9djlmpk4g1-python3.11-mocket-3.12.2.drv",[…
            → /nix/store/70k3mx67m68shafb2if62d9djlmpk4g1-python3.11-mocket-3.12.2.drv
            └───/: …hook.drv",["out"]),("/nix/store/npma10ib17drcqfhrki6smx7c7k9kqs6-python3.11-fastapi-0.104.1.drv"…
                → /nix/store/npma10ib17drcqfhrki6smx7c7k9kqs6-python3.11-fastapi-0.104.1.drv
                └───/: …11.7.drv",["out"]),("/nix/store/axjlpsdasrdphrgq5nwqkrki2rk92baj-python3.11-pydantic-settings-2.…
                    → /nix/store/axjlpsdasrdphrgq5nwqkrki2rk92baj-python3.11-pydantic-settings-2.1.0.drv
                    └───/: …hook.drv",["out"]),("/nix/store/dq746k4xd9063s5wliymy6nl3waw5b77-python3.11-pytest-examples-0.0.…
                        → /nix/store/dq746k4xd9063s5wliymy6nl3waw5b77-python3.11-pytest-examples-0.0.10.drv
                        └───/: …k.sh.drv",["out"]),("/nix/store/xr2bnmk8ggpp4vaibz0lkxivss03r00i-ruff-0.1.13.drv",["out"]),(>
                            → /nix/store/xr2bnmk8ggpp4vaibz0lkxivss03r00i-ruff-0.1.13.drv
```
