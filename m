From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Xen Orchestra
Date: Sat, 06 Apr 2024 02:48:06 +0000
Message-ID: <301991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301991
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not actually sure if trying to package this is a good idea, but here it is anyway.

Xen Orchestra is some kind of management frontend for (also?) XCP-ng (and XenServer? - which is apparently the Citrix variant?).
Apparently doing a source build will get you the full-featured version.  You don't need to use XCP-ng to use Xen Orchestra, the below is provided for additional context.

https://xen-orchestra.com/docs/
```
XO (Xen Orchestra) is a complete solution to visualize, manage, backup and delegate your XCP-ng (or XenServer) infrastructure. No agent is required for it to work.

It provides a web UI, a CLI and a REST API, while also getting a Terraform provider among other connectors/plugins.
```

For additional background:
XCP-ng is a Xen based hypervisor distribution (something like that?) which (IIUC?) doesn't really provide a management interface, and one way to manage it is a Xen Orchestra instance you can run also as a guest, or on a separate system, and communicates with and controls the XCP-ng server.

https://docs.xcp-ng.org/
```
XCP-ng is a high performance enterprise level virtualization platform with a rich ecosystem, that can be integrated in an entire stack to do management and backup for it (see [Xen Orchestra](https://docs.xcp-ng.org/management/manage-at-scale/xo-web-ui/) section for that). XCP-ng stands for Xen Cloud Platform - next generation: it is the modern successor to XCP, initially created as an Open Source version of Citrix XenServer back in 2010.

XCP-ng is -by default- a [secure platform](https://docs.xcp-ng.org/project/security/) to run any kind of virtualization workload, while being managed by a [central administration console](https://docs.xcp-ng.org/management/manage-at-scale/xo-web-ui/), integrated with an API and CLI but also compatible with Packer, Terraform and Ansible.
```

Some helpful resources:
- https://github.com/ronivay/xen-orchestra-docker
- https://forums.lawrencesystems.com/t/how-to-build-xen-orchestra-from-sources-2024/19913
- https://github.com/ronivay/XenOrchestraInstallerUpdater/blob/master/xo-vm-import.sh
  - side-note: I'm not sure how this variant differs: https://github.com/Jarli01/xenorchestra_installer
- https://xen-orchestra.com/docs/installation.html#from-the-sources 
  - `We don't provide pro support for this installation method. We cannot guarantee anything if it's used in production. Use it at your own risk!`
    - A note on this warning: https://xen-orchestra.com/docs/installation.html#banner-and-warnings
  - `Please consider using XOA before trying to play with the manual build, which can be difficult if you are not used to NodeJS and NPM.`
  - `As you may have seen in other parts of the documentation, XO is composed of two parts: xo-server and xo-web. They can be installed separately, even on different machines, but for the sake of simplicity we will set them up together.`

There are some helpful videos (for example) here for additional context:
- https://www.youtube.com/@LAWRENCESYSTEMS/search?query=xen 
- https://www.youtube.com/@LAWRENCESYSTEMS/search?query=xcp

**Metadata**

* homepage URL: https://xen-orchestra.com/
* source URL: https://github.com/vatesfr/xen-orchestra
* license: agpl3?
* platforms: linux?

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301991
