From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: strapi
Date: Thu, 11 Apr 2024 12:25:23 +0000
Message-ID: <303345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303345
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

[Strapi](https://github.com/strapi/strapi) is a great looking headless CMS, that seems really popular and dynamic (60k stars on github). Would be great to provide a NixOs module for loading it. It can be really customized (by default it creates like a nodejs project that you can extend at will), but the default project already seems to provide most options one might want from this tool (authentication, permissions, content management, content type builder & file upload), and a docker is also shared by the team.

**Metadata**

* homepage URL: https://strapi.io/
* source URL: https://github.com/strapi/strapi
* license: Mix of a MIT Expat & the ee/ folder contains the entreprised version with a custom license [here](https://github.com/strapi/strapi/blob/a76b557047e9ef1c168dbf1b6cf879bcc3022de6/packages/core/admin/ee/LICENSE) but I don't think we need/want/can package this part (this basically adds single sign on integration, reviews, and audit logs).
* platforms: unix, linux, darwin

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303345
