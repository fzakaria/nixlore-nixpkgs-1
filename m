From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errands: 46.1 -> 46.2
Date: Mon, 20 May 2024 16:36:41 +0000
Message-ID: <313174.c2120805344@nixpkgs.nixlore.dev>
In-Reply-To: <313174@nixpkgs.nixlore.dev>
References: <313174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313174#issuecomment-2120805344
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix build .#errands
> tree result/
 result
├──  bin
│  ├──  .errands-wrapped
│  └──  errands
├──  nix-support
│  └──  propagated-build-inputs
└──  share
   ├──  applications
   │  └──  io.github.mrvladus.List.desktop
   ├──  dbus-1
   │  └──  services
   │     └──  io.github.mrvladus.List.service
   ├──  errands
   │  ├──  errands
   │  │  ├──  lib
   │  │  │  ├──  sync
   │  │  │  │  ├──  providers
   │  │  │  │  │  ├──  caldav.py
   │  │  │  │  │  └──  nextcloud.py
   │  │  │  │  └──  sync.py
   │  │  │  ├──  animation.py
   │  │  │  ├──  data.py
   │  │  │  ├──  goa.py
   │  │  │  ├──  gsettings.py
   │  │  │  ├──  logging.py
   │  │  │  ├──  markup.py
   │  │  │  ├──  notifications.py
   │  │  │  ├──  plugins.py
   │  │  │  └──  utils.py
   │  │  ├──  utils
   │  │  ├──  widgets
   │  │  │  ├──  shared
   │  │  │  │  ├──  components
   │  │  │  │  │  ├──  boxes.py
   │  │  │  │  │  ├──  buttons.py
   │  │  │  │  │  ├──  controllers.py
   │  │  │  │  │  ├──  dialogs.py
   │  │  │  │  │  ├──  entries.py
   │  │  │  │  │  ├──  header_bar.py
   │  │  │  │  │  ├──  menus.py
   │  │  │  │  │  └──  toolbar_view.py
   │  │  │  │  ├──  task_toolbar
   │  │  │  │  │  ├──  __init__.py
   │  │  │  │  │  ├──  attachments_window.py
   │  │  │  │  │  ├──  datetime_window.py
   │  │  │  │  │  ├──  notes_window.py
   │  │  │  │  │  └──  toolbar.py
   │  │  │  │  ├──  color_selector.py
   │  │  │  │  ├──  datetime_picker.py
   │  │  │  │  ├──  sidebar_item.py
   │  │  │  │  └──  titled_separator.py
   │  │  │  ├──  tags
   │  │  │  │  ├──  tags.py
   │  │  │  │  └──  tags_sidebar_row.py
   │  │  │  ├──  task_list
   │  │  │  │  ├──  task_list.py
   │  │  │  │  └──  task_list_sidebar_row.py
   │  │  │  ├──  today
   │  │  │  │  ├──  today.py
   │  │  │  │  ├──  today_sidebar_row.py
   │  │  │  │  └──  today_task.py
   │  │  │  ├──  trash
   │  │  │  │  ├──  trash.py
   │  │  │  │  └──  trash_sidebar_row.py
   │  │  │  ├──  loading_page.py
   │  │  │  ├──  preferences.py
   │  │  │  ├──  sidebar.py
   │  │  │  ├──  task.py
   │  │  │  └──  window.py
   │  │  ├──  application.py
   │  │  └──  state.py
   │  └──  errands.gresource
   ├──  glib-2.0
   ├──  gsettings-schemas
   │  └──  errands-46.2
   │     └──  glib-2.0
   │        └──  schemas
   │           ├──  gschemas.compiled
   │           └── 󰗀 io.github.mrvladus.List.gschema.xml
   ├──  icons
   │  ├──  hicolor
   │  │  ├──  scalable
   │  │  │  └──  apps
   │  │  │     ├── 󰕙 io.github.mrvladus.List.Devel.svg
   │  │  │     └── 󰕙 io.github.mrvladus.List.svg
   │  │  └──  symbolic
   │  │     └──  apps
   │  │        ├── 󰕙 errands-add-symbolic.svg
   │  │        ├── 󰕙 errands-add-tag-symbolic.svg
   │  │        ├── 󰕙 errands-appearance-symbolic.svg
   │  │        ├── 󰕙 errands-attachment-symbolic.svg
   │  │        ├── 󰕙 errands-calendar-symbolic.svg
   │  │        ├── 󰕙 errands-check-toggle-symbolic.svg
   │  │        ├── 󰕙 errands-click-symbolic.svg
   │  │        ├── 󰕙 errands-clock-symbolic.svg
   │  │        ├── 󰕙 errands-close-symbolic.svg
   │  │        ├── 󰕙 errands-color-symbolic.svg
   │  │        ├── 󰕙 errands-copy-symbolic.svg
   │  │        ├── 󰕙 errands-daytime-morning-symbolic.svg
   │  │        ├── 󰕙 errands-daytime-sunset-symbolic.svg
   │  │        ├── 󰕙 errands-delete-all-symbolic.svg
   │  │        ├── 󰕙 errands-edit-symbolic.svg
   │  │        ├── 󰕙 errands-folder-symbolic.svg
   │  │        ├── 󰕙 errands-info-symbolic.svg
   │  │        ├── 󰕙 errands-lists-symbolic.svg
   │  │        ├── 󰕙 errands-more-symbolic.svg
   │  │        ├── 󰕙 errands-notes-symbolic.svg
   │  │        ├── 󰕙 errands-notification-symbolic.svg
   │  │        ├── 󰕙 errands-priority-set-symbolic.svg
   │  │        ├── 󰕙 errands-priority-symbolic.svg
   │  │        ├── 󰕙 errands-progressbar-symbolic.svg
   │  │        ├── 󰕙 errands-restore-symbolic.svg
   │  │        ├── 󰕙 errands-right-symbolic.svg
   │  │        ├── 󰕙 errands-select-symbolic.svg
   │  │        ├── 󰕙 errands-settings-symbolic.svg
   │  │        ├── 󰕙 errands-share-symbolic.svg
   │  │        ├── 󰕙 errands-sidebar-left-symbolic.svg
   │  │        ├── 󰕙 errands-sidebar-right-symbolic.svg
   │  │        ├── 󰕙 errands-sync-symbolic.svg
   │  │        ├── 󰕙 errands-tag-add-symbolic.svg
   │  │        ├── 󰕙 errands-tag-symbolic.svg
   │  │        ├── 󰕙 errands-theme-dark-symbolic.svg
   │  │        ├── 󰕙 errands-theme-light-symbolic.svg
   │  │        ├── 󰕙 errands-theme-system-symbolic.svg
   │  │        ├── 󰕙 errands-toolbar-symbolic.svg
   │  │        ├── 󰕙 errands-trash-full-symbolic.svg
   │  │        ├── 󰕙 errands-trash-symbolic.svg
   │  │        ├── 󰕙 errands-up-symbolic.svg
   │  │        └── 󰕙 io.github.mrvladus.List-symbolic.svg
   │  └── 󰕙 io.github.mrvladus.List.Source.svg
   ├──  locale
   │  ├──  ar
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  ca
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  cs
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  da_DK
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  de
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  el
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  en_GB
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  es
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  eu
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  fa
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  fr
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  hr
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  hu
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  it
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  ja
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  nl
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  oc
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  pl
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  pt_BR
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  ru
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  tr
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  uk
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  ├──  zh_CN
   │  │  └──  LC_MESSAGES
   │  │     └──  errands.mo
   │  └──  zh_TW
   │     └──  LC_MESSAGES
   │        └──  errands.mo
   └──  metainfo
      └── 󰗀 io.github.mrvladus.List.metainfo.xml
```
