From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to start yubioath-flutter
Date: Tue, 21 May 2024 03:13:32 +0000
Message-ID: <313292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313292
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Additional context

Terminal outputs:

```
** (yubioath-flutter:66464): CRITICAL **: 11:04:30.824: FlBinaryMessenger *fl_engine_get_binary_messenger(FlEngine *): assertion 'FL_IS_ENGINE(self)' faile
d                                                                                                                                                          
                                                                                                                                                           
** (yubioath-flutter:66464): CRITICAL **: 11:04:30.824: FlTextureRegistrar *fl_engine_get_texture_registrar(FlEngine *): assertion 'FL_IS_ENGINE(self)' fai
led                                                                                                                                                        
                                                                                                                                                           
** (yubioath-flutter:66464): CRITICAL **: 11:04:30.824: FlPluginRegistrar *fl_plugin_registrar_new(FlView *, FlBinaryMessenger *, FlTextureRegistrar *): as
sertion 'FL_IS_BINARY_MESSENGER(messenger)' failed                                                                                                         
                                                                                                                                                           
** (yubioath-flutter:66464): CRITICAL **: 11:04:30.824: FlView *fl_plugin_registrar_get_view(FlPluginRegistrar *): assertion 'FL_IS_PLUGIN_REGISTRAR(self)'
 failed                                                                                                                                                    

(yubioath-flutter:66464): Gtk-CRITICAL **: 11:04:30.824: gtk_drag_dest_set: assertion 'GTK_IS_WIDGET (widget)' failed

(yubioath-flutter:66464): Gtk-CRITICAL **: 11:04:30.824: gtk_drag_dest_get_target_list: assertion 'GTK_IS_WIDGET (widget)' failed

(yubioath-flutter:66464): Gtk-CRITICAL **: 11:04:30.824: gtk_drag_dest_set_target_list: assertion 'GTK_IS_WIDGET (widget)' failed

** (yubioath-flutter:66464): CRITICAL **: 11:04:30.824: FlBinaryMessenger *fl_plugin_registrar_get_messenger(FlPluginRegistrar *): assertion 'FL_IS_PLUGIN_
REGISTRAR(self)' failed

** (yubioath-flutter:66464): CRITICAL **: 11:04:30.824: FlMethodChannel *fl_method_channel_new(FlBinaryMessenger *, const gchar *, FlMethodCodec *): assert
ion 'FL_IS_BINARY_MESSENGER(messenger)' failed

** (yubioath-flutter:66464): CRITICAL **: 11:04:30.824: void fl_method_channel_set_method_call_handler(FlMethodChannel *, FlMethodChannelMethodCallHandler,
 gpointer, GDestroyNotify): assertion 'FL_IS_METHOD_CHANNEL(self)' failed

(yubioath-flutter:66464): GLib-GObject-CRITICAL **: 11:04:30.824: invalid (NULL) pointer instance

(yubioath-flutter:66464): GLib-GObject-CRITICAL **: 11:04:30.824: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(yubioath-flutter:66464): GLib-GObject-CRITICAL **: 11:04:30.824: invalid (NULL) pointer instance

(yubioath-flutter:66464): GLib-GObject-CRITICAL **: 11:04:30.825: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(yubioath-flutter:66464): GLib-GObject-CRITICAL **: 11:04:30.825: invalid (NULL) pointer instance

(yubioath-flutter:66464): GLib-GObject-CRITICAL **: 11:04:30.825: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

** (yubioath-flutter:66464): CRITICAL **: 11:04:30.825: FlBinaryMessenger *fl_engine_get_binary_messenger(FlEngine *): assertion 'FL_IS_ENGINE(self)' failed

** (yubioath-flutter:66464): CRITICAL **: 11:04:30.825: FlTextureRegistrar *fl_engine_get_texture_registrar(FlEngine *): assertion 'FL_IS_ENGINE(self)' failed
```

I've tried updating to 7.0.0, builds successfully but cannot start, with the same error.

### Notify maintainers

@lukegb 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6-zen1, NixOS, 24.05 (Uakari), 24.05.20240519.6c0b7a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - nixpkgs: `/nix/store/r8nhgnkxacbnf4kv8kdi8b6ks3k9b16i-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313292
