From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfarer: init at 1.2.4
Date: Tue, 09 Apr 2024 07:53:11 +0000
Message-ID: <302772.r1988366702@nixpkgs.nixlore.dev>
In-Reply-To: <302772@nixpkgs.nixlore.dev>
References: <302772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302772#pullrequestreview-1988366702
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Others lgtm, runs fine, can't record because I'm using hyprland :(

```
=> tree ./result/ -a
./result/
├── bin
│   ├── wayfarer
│   └── .wayfarer-wrapped
└── share
    ├── applications
    │   └── org.stronnag.wayfarer.desktop
    ├── glib-2.0
    ├── gsettings-schemas
    │   └── wayfarer-1.2.4
    │       └── glib-2.0
    │           └── schemas
    │               ├── gschemas.compiled
    │               └── org.stronnag.wayfarer.gschema.xml
    └── icons
        └── hicolor
            └── scalable
                └── apps
                    └── wayfarer.svg
```

Reviewed-by: Aleksanaa <Aleksanaa@users.noreply.github.com>
