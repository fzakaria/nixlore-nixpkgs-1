From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dialect: 2.4.1 -> 2.4.2
Date: Mon, 05 Aug 2024 19:41:54 +0000
Message-ID: <332326.c2269783887@nixpkgs.nixlore.dev>
In-Reply-To: <332326@nixpkgs.nixlore.dev>
References: <332326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332326#issuecomment-2269783887
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/64yq9nq141bgg4ivzb5n11v0bwsd9nv2-dialect-2.4.2/share/dialect/dialect/providers/modules/bing.py:82: SyntaxWarning: invalid escape sequence '\['
  params = re.findall("var params_AbusePreventionHelper = \[(.*?)\];", data)[0]  # noqa
```

(Also present in previous release)
