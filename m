From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: kodiPackages.sling
Date: Wed, 06 Dec 2023 16:24:51 +0000
Message-ID: <272503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272503
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Allows using kodi with sling.

Things I noticed missing in its dependencies:

- requests-oauthlib

**Metadata**

* homepage URL: https://github.com/d21spike/plugin.video.sling
* source URL: https://github.com/d21spike/plugin.video.sling
* license: GPL-3.0-only
* platforms: unix, linux, darwin

 Addon.xml
```xml
addon id="plugin.video.sling" version="2023.05.01.1" name="Sling" provider-name="d21spike, eracknaphobia">
    <requires>
        <import addon="xbmc.python" version="3.0.0"/>
        <import addon="script.module.requests" />
        <import addon="script.module.inputstreamhelper"/>
        <import addon="script.module.requests_oauthlib"/>
        <import addon="script.module.xmltodict"/>
        <import addon="script.module.pytz"/>
        <import addon="script.module.kodi-six" />
    </requires>
    <extension point="xbmc.python.pluginsource" library="default.py">
        <provides>video</provides>
    </extension>
    <extension point="xbmc.service" library="service.py" start="startup" />
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272503
