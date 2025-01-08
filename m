From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: OpenTodoList
Date: Wed, 08 Jan 2025 10:54:52 +0000
Message-ID: <372096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372096
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

OpenTodoList is a todo list and note taking application. It is designed to run on a variety of operating systems, including both Desktop systems like Linux, macOS and Windows as well as mobile systems such as Android.

OpenTodoList provides several strategies to achieve synchronization. First of all, the app has support for some cloud platforms built in. Currently, we support the following servers to synchronize your data:
- NextCloud.
- ownCloud.
- **Generic WebDAV servers**. Note that there are a lot of different WebDAV implementations out there, some of them not following the WebDAV standard as closely as others. Hence, if you encounter issues synchronizing with some servers, please report these incidents.
- Dropbox

In addition, as a Library in OpenTodoList is simply a directory consisting of several files and sub-directories, you can use any third party synchronization tool (e.g. DropBox) to synchronize it between your devices.

## Metadata

* homepage URL: https://opentodolist.rpdev.net
* source URL: https://github.com/mhoeher/opentodolist
* license: gpl3
* platforms: linux (et al.)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372096
