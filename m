From: "specter42" <specter42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/home-assistant:_I_can't_parse_a_string_in_=E2=80=9Cui?= =?utf-8?q?=5Flovelace.yaml=E2=80=9D_with_an_exclamation_mark_in_it.?=
Date: Mon, 04 Nov 2024 22:11:27 +0000
Message-ID: <352651.c2455805375@nixpkgs.nixlore.dev>
In-Reply-To: <352651@nixpkgs.nixlore.dev>
References: <352651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352651#issuecomment-2455805375
X-GitHub-Login: specter42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your help. The string is now correctly written to ui_lovelace.yaml. Unfortunately, what no longer works is building my custom components with buildHomeAssistantComponent.
```
error: A definition for option `services.home-assistant.customComponents' is not of type `list of package that is a Home Assistant component'. Definition values:
- In `/nix/store/d6cm94id81yw1n4zg91x7mk6k89jway2-source/nixos/_mixins/services/homeassistant.nix':
{
ui_lovelace_minimalist = <derivation python3.12-UI-Lovelace-Minimalist-ui_lovelace_minimalist-1.3.10>;
}

```
