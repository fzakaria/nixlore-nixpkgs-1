From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor: Bus error (core dumped)
Date: Fri, 17 May 2024 15:38:12 +0000
Message-ID: <312266.c2117867869@nixpkgs.nixlore.dev>
In-Reply-To: <312266@nixpkgs.nixlore.dev>
References: <312266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312266#issuecomment-2117867869
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also complains about parsing the auto-update response (which is unwanted on Nix anyway).

`[2024-05-16T19:09:31+02:00 ERROR auto_update] auto-update failed: error:error deserializing release`. I have this (and more) in settings.json to disable a bunch of phone-home behavior:

```json
{
  "telemetry": {
    "diagnostics": false,
    "metrics": false
  },
  "server_url": "https://disable-stupid-crap.zed.invalid",
  "auto_update": false,
}
```
