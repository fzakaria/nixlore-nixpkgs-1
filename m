From: "ChandlerSwift" <ChandlerSwift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: owntracks-recorder
Date: Sun, 29 Dec 2024 03:00:19 +0000
Message-ID: <368984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368984
X-GitHub-Login: ChandlerSwift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

> Store and access data published by OwnTracks apps 

Owntracks is a self-hostable location tracking app. Normally, an MQTT broker is responsible for handling location updates. However, for data permanence, the recorder (this application) can be run to log location updates and present an HTTP API and web UI for current and historical data.

## Metadata

* homepage URL: https://owntracks.org/
* source URL: https://github.com/owntracks/recorder
* license: gpl2+
* platforms: unsure -- at least linux, but probably also others? BSDs are mentioned in the docs, and it's not obvious to me why this wouldn't build for darwin.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368984
